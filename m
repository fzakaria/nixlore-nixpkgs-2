From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sheldon: init at 0.6.6
Date: Sun, 12 Jun 2022 20:19:18 +0000
Message-ID: <177024.c1153283458@nixpkgs.nixlore.dev>
In-Reply-To: <177024@nixpkgs.nixlore.dev>
References: <177024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177024#issuecomment-1153283458
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ok I've rerun the build on local, and can confirm that adding `curl` to nativeBuildInputs for darwin fixes the build.

Does adding to buildInputs not suffice? Just asking to be sure since I couldn't grep any other package which adds curl as nativebuildinput.
