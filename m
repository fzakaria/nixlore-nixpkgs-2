From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Sat, 03 Sep 2022 20:03:07 +0000
Message-ID: <176025.c1236190964@nixpkgs.nixlore.dev>
In-Reply-To: <176025@nixpkgs.nixlore.dev>
References: <176025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176025#issuecomment-1236190964
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh ok good, and do you need to write the as_token and hs_token directly in the nix config in this module ?

No, I have those in my `whatsapp-registration.yaml` file, so they are not world-readable in the nix store. But I may have made some local modifications compared to this PR that make this work, not sure. I'll compare my code to the code in this PR in the following days, as I find some time and then suggest some more improvements.
I was a little discouraged from making more improvement suggestions by the lack of a response from the @Vskilet but now that he's back, this is no longer the case.
