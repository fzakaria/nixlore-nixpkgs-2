From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ferdi: init at 5.5.0; franz: 5.4.1 -> 5.5.0
Date: Sun, 05 Jul 2020 17:50:03 +0000
Message-ID: <92155.c653918327@nixpkgs.nixlore.dev>
In-Reply-To: <92155@nixpkgs.nixlore.dev>
References: <92155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92155#issuecomment-653918327
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just an FYI: the way this is written now, it won't be able to be updated with nixpkgs-update/r-ryantm because it has two packages with two src derivations in the same file. If you want automatic updates, please consider splitting it into three files, one with the generic builder and one for each of the packages.
