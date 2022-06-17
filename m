From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: startx display manager does not support autoLogin.
Date: Fri, 17 Jun 2022 13:02:48 +0000
Message-ID: <177924.c1158849960@nixpkgs.nixlore.dev>
In-Reply-To: <177924@nixpkgs.nixlore.dev>
References: <177924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177924#issuecomment-1158849960
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

autologin for just one tty isn't easy at the moment. you could conceivably [write a service](https://nixos.org/manual/nixos/stable/#sec-writing-modules) that prepares tty1 with the appropriate permissions and then runs your startx wrapper afterwards, but hooking that up correctly may require some experimentation

if you've just switched from another distro you might be best off using lightdm for now
