From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqldef: init at 0.12.7
Date: Sun, 09 Oct 2022 13:14:47 +0000
Message-ID: <158959.c1272540324@nixpkgs.nixlore.dev>
In-Reply-To: <158959@nixpkgs.nixlore.dev>
References: <158959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158959#issuecomment-1272540324
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-158959]$ cat <<EOF | ./results/sqldef/bin/psqldef -U postgres -W ******** -h 172.17.0.2 -p 5432 test
create table items (
  item_id integer primary key,
  item_name varchar(100)
);
EOF
-- Apply --
create table items (
  item_id integer primary key,
  item_name varchar(100)
);


```
looks good to me.
