From: "scintill" <scintill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud fails code integrity check
Date: Sun, 25 Sep 2022 07:54:14 +0000
Message-ID: <192400.c1257141720@nixpkgs.nixlore.dev>
In-Reply-To: <192400@nixpkgs.nixlore.dev>
References: <192400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192400#issuecomment-1257141720
X-GitHub-Login: scintill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, working with upstream would be best.

I found an undocument config.php option, `'integrity.check.disabled' => true` that got rid of the warning (you may have to re-run the scan, which is an option provided in the warning.) I recommend against disabling it this way in the official NixOS packaging, but maybe this is useful for individual users.
