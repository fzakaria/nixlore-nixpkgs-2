From: "kvark" <kvark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM start failed, possibly related to wpa_supplicant
Date: Sun, 17 Oct 2021 18:11:13 +0000
Message-ID: <99184.c945169658@nixpkgs.nixlore.dev>
In-Reply-To: <99184@nixpkgs.nixlore.dev>
References: <99184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99184#issuecomment-945169658
X-GitHub-Login: kvark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My problem was caused by some of the folders owned by the user instead of root, which in turn was caused by #141557.
