From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carapace: init at 0.8.5
Date: Sun, 30 Jan 2022 15:17:18 +0000
Message-ID: <156917.c1025165015@nixpkgs.nixlore.dev>
In-Reply-To: <156917@nixpkgs.nixlore.dev>
References: <156917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156917#issuecomment-1025165015
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildGoModule has a “subPackages” as well as a “tags” option to make this easy. Something like 
```
subPackages = [ "./cmd/carapace" ];
tags = [“release”];
```
Will work, and then removing the gitMinimal and “git init”.
