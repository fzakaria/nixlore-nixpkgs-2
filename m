From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fdroidserver: use ruamel.yaml 0.17.21
Date: Mon, 11 Sep 2023 11:56:11 +0000
Message-ID: <254518.c1713730470@nixpkgs.nixlore.dev>
In-Reply-To: <254518@nixpkgs.nixlore.dev>
References: <254518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254518#issuecomment-1713730470
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there an easy way to verify whether this fixes the issue it intends to fix?

You can download https://gitlab.com/fdroid/fdroiddata/-/blob/master/metadata/com.looker.droidify.yml to `./metadata/com.looker.droidify.yml` directory. Then run `fdroid rewritemeta com.looker.droidify`. Without this change the metadata file will be changed.

By the way, F-Droid always uses fdroidserver from master so this still doesn't always output the same file as upstream. I'm not sure if I should update fdroidserver to master.
