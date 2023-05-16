From: "1sixth" <1sixth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql_15 requires granting permissions on schema public, ensureUsers insufficient
Date: Tue, 16 May 2023 11:06:41 +0000
Message-ID: <216989.c1549454660@nixpkgs.nixlore.dev>
In-Reply-To: <216989@nixpkgs.nixlore.dev>
References: <216989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216989#issuecomment-1549454660
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I understand correctly, to support the `services.nextcloud` module, the `services.postgresql` module needs to provide a way to either set the owner of the database or to grant permissions on a schema.

Check out https://github.com/NixOS/nixpkgs/pull/203474.
