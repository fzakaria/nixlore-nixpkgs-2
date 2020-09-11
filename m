From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newman: init at 5.2.0
Date: Fri, 11 Sep 2020 10:03:14 +0000
Message-ID: <92986.rc486942998@nixpkgs.nixlore.dev>
In-Reply-To: <92986.patch.554c1c4c24a2@nixpkgs.nixlore.dev>
References: <92986@nixpkgs.nixlore.dev> <92986.patch.554c1c4c24a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92986#discussion_r486942998
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/newman/package.json b/pkgs/development/web/newman/package.json
> @@ -0,0 +1,3 @@
> +[
> +  { "newman": "git+https://github.com/postmanlabs/newman.git#v5.1.2" }

What's wrong with just `"newman"`? It will save you the trouble of manually updating it yourself.
