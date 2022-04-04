From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pam_mount: fix unmounting and add module config options
Date: Mon, 04 Apr 2022 21:23:38 +0000
Message-ID: <167215.c1088026912@nixpkgs.nixlore.dev>
In-Reply-To: <167215@nixpkgs.nixlore.dev>
References: <167215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167215#issuecomment-1088026912
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **The new module options:** This looks good. The defaults are set such that users don't have to change anything to maintain the current functionality; Meaning, the change is backwards compatible.
- **The bug fix:** I don't know enough about PAM to have an opinion. But given that PAM is a crucial component, I recommend adding a NixOS test to confirm the behaviour is correct.
- **Adding hxtools:** This concerns me because it's a basket of tools from what appears to be a random website. Due to the critical nature of PAM, I'm not comfortable having it execute programs that are not well reviewed. Where's the documentation which states that `ofl` should be used?
