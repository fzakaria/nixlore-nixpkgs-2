From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-launchers: init at 0.2.0
Date: Tue, 21 Jul 2020 16:12:12 +0000
Message-ID: <93189.c661955618@nixpkgs.nixlore.dev>
In-Reply-To: <93189@nixpkgs.nixlore.dev>
References: <93189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93189#issuecomment-661955618
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @berbiche.

I updated the PR to wrap `nwgbar`. I think it might be simpler that way. It will work if someone is using his own bar.json.

The closure's size doesn't seem to change much:
/nix/store/nrhy46w551h9md9hbk69cckxlg76wwcr-nwg-launchers-0.2.0	 182.1M
/nix/store/i5slffzzkv9fw98r4ybgdpq2mkkmmwix-nwg-launchers-0.2.0	 197.0M (with swaylock)

We could have an option to wrap it optionally. And maybe have 2 version in `all-packages.nix` to ensure it's in the cache for everyone but I think it's simpler to just always wrap.

I'm very open to comments. Especially from people with more experience with Nix than me.
