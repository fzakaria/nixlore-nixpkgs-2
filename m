From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sheldon: init at 0.6.6
Date: Sun, 12 Jun 2022 20:16:01 +0000
Message-ID: <177024.c1153282808@nixpkgs.nixlore.dev>
In-Reply-To: <177024@nixpkgs.nixlore.dev>
References: <177024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177024#issuecomment-1153282808
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok I've rerun the build on local, and can confirm that adding `curl` to nativeBuildInputs for darwin fixes the build.

The ci issue is unrelated, and like you mentioned probably due to some borg thing right now.
