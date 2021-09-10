From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use --verbatim-files-from in dockerTools
Date: Fri, 10 Sep 2021 17:26:41 +0000
Message-ID: <137302.c917080583@nixpkgs.nixlore.dev>
In-Reply-To: <137302@nixpkgs.nixlore.dev>
References: <137302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137302#issuecomment-917080583
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've only found this line that uses `tar --files-from` (where argument isn't `/dev/null`). Will look into creating a test where `-evil` file is put into image
