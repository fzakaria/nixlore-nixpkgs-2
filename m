From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pipewire 0.3.31
Date: Tue, 29 Jun 2021 11:43:06 +0000
Message-ID: <128540.c870521978@nixpkgs.nixlore.dev>
In-Reply-To: <128540@nixpkgs.nixlore.dev>
References: <128540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128540#issuecomment-870521978
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, Wireplumber should be in a separate derivation and disabled in pipewire core builds. It is developed somewhat separately and at its own pace after all.
