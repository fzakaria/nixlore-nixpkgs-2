From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen sharing does not work on kde wayland + pipewire
Date: Sat, 20 Nov 2021 15:49:36 +0000
Message-ID: <145174.c974669570@nixpkgs.nixlore.dev>
In-Reply-To: <145174@nixpkgs.nixlore.dev>
References: <145174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145174#issuecomment-974669570
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here my thoughts:
`xdp-kde-screencast: zkde_screencast_unstable_v1 does not seem to be available` is suspect,especially after 
```
XDP: portal implementation supports org.freedesktop.impl.portal.ScreenCast
XDP: portal implementation supports org.freedesktop.impl.portal.Screenshot
XDP: portal implementation supports org.freedesktop.impl.portal.RemoteDesktop
```
```
XDP: screen cast session owned by ':1.61' created
XDP: screen cast session owned by ':1.61' closed
```
also look suspect
