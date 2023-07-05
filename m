From: "crawford" <crawford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `matrix-synapse` 1.86.0 unable to launch: `sqlite3.IntegrityError: UNIQUE constraint failed: temp_user_filters.user_id`
Date: Wed, 05 Jul 2023 18:26:45 +0000
Message-ID: <239833.c1622264731@nixpkgs.nixlore.dev>
In-Reply-To: <239833@nixpkgs.nixlore.dev>
References: <239833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239833#issuecomment-1622264731
X-GitHub-Login: crawford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, thanks. It looks like those notes were added after I did my installation (added in [2021](https://github.com/matrix-org/synapse/commit/f95e7a03fa66e00b581d11f17244bf1701559f6c) and [2022](https://github.com/matrix-org/synapse/commit/3c758d9808ddc00ee96c5426dda3caea356c8745)). I'll have to figure out the migration process.

I think a note in the upgrade instructions of the manual would be sufficient - just something to retroactively draw attention to the deprecation upstream.
