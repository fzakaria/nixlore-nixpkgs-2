From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password-gui: Patch op-ssh-sign to work
Date: Sun, 09 Oct 2022 13:16:16 +0000
Message-ID: <193454.c1272540627@nixpkgs.nixlore.dev>
In-Reply-To: <193454@nixpkgs.nixlore.dev>
References: <193454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193454#issuecomment-1272540627
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps it is used for U2F key functionality? I cannot remember if I logged in to my client with my key last time though so I cannot say if it works as is or not.

I think we should patchelf it too, but not wrap it until we find someone using/needing it and the need of a wrapper?
