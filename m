From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Fri, 07 Oct 2022 10:17:27 +0000
Message-ID: <192285.c1271404969@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#issuecomment-1271404969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use some sql to check if the database exists before executing the setup script and secrets can be replaced from files with replace-secret or use systemd's EnvironmentFile.

NixOS mostly uses nginx and if there is more than adding the server to an upstream there should be some help to get it into nginx. The nextcloud module is a good example.
