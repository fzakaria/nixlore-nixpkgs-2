From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_jsonschema: init at unstable-2023-07-23
Date: Wed, 02 Aug 2023 17:03:32 +0000
Message-ID: <246803.c1662608311@nixpkgs.nixlore.dev>
In-Reply-To: <246803@nixpkgs.nixlore.dev>
References: <246803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246803#issuecomment-1662608311
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, so I think for right now probably just having *one* extension is enough, just to make sure this stuff doesn't fall apart. The supabase folks are receptive to bumping `pgrx`.

Of course that's a gateway drug to adding more. And I have some extra `$WORK` that would ideally upstream a couple extensions using PGRX (3 or so), but timescale and this is probably enough for now while we sort out things like Darwin being on fire and make sure nothing bitrots or crumbles.
