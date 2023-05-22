From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] youtrack: 2022.3.65371 -> 2023.1.17582
Date: Mon, 22 May 2023 06:53:30 +0000
Message-ID: <231905.r1435899878@nixpkgs.nixlore.dev>
In-Reply-To: <231905@nixpkgs.nixlore.dev>
References: <231905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231905#pullrequestreview-1435899878
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As the migration is a manual process (even with the migration script it requires clicking through a setup wizard), the new version should be added as a new package, and then the default package is selected based on `config.system.stateVersion`.
Simlar to postgres, users should perform the manual upgrade(s) by [making backups, ] setting the `services.youtrack.package = pkgs.youtrack_2023_1` and then taking care of the state migration.
