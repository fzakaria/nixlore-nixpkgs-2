From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: pin aiounifi to v28
Date: Tue, 02 Nov 2021 02:31:18 +0000
Message-ID: <144119.c957042695@nixpkgs.nixlore.dev>
In-Reply-To: <144119@nixpkgs.nixlore.dev>
References: <144119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144119#issuecomment-957042695
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same, without the patches, and I'm building it through `nixos-rebuild build`.  I added a trace in `useComponent`, and unifi component isn't used. just enabled autoExtraComponents, and it works, even though that option is default true and nothing else affects it?
