From: "SkyLeite" <SkyLeite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon RX 7900 XTX not supported
Date: Fri, 10 Feb 2023 18:17:47 +0000
Message-ID: <207552.c1426171811@nixpkgs.nixlore.dev>
In-Reply-To: <207552@nixpkgs.nixlore.dev>
References: <207552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207552#issuecomment-1426171811
X-GitHub-Login: SkyLeite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version of Mesa in unstable (22.3) still has quite a few bugs with the 7900 XTX, particularly related to crashes. Looking at the Mesa repository it seems like there have been multiple fixes submitted recently, but unfortunately I couldn't get Mesa 23 (which includes these fixes) to work reliably either.
