From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: 1.10.6 -> 2.0.1
Date: Sun, 24 Sep 2023 17:00:21 +0000
Message-ID: <256997.c1732620199@nixpkgs.nixlore.dev>
In-Reply-To: <256997@nixpkgs.nixlore.dev>
References: <256997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256997#issuecomment-1732620199
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
[nix-shell:~/.cache/nixpkgs-review/pr-256997]$ ./results/mongosh/bin/mongosh
Current Mongosh Log ID:	65106ab5415753301b452c27
Connecting to:		mongodb://127.0.0.1:27017/?directConnection=true&serverSelectionTimeoutMS=2000&appName=mongosh+2.0.1
Using MongoDB:		6.0.10
Using Mongosh:		2.0.1

For mongosh info see: https://docs.mongodb.com/mongodb-shell/


To help improve our products, anonymous usage data is collected and sent to MongoDB periodically (https://www.mongodb.com/legal/privacy-policy).
You can opt-out by running the disableTelemetry() command.

------
   The server generated these startup warnings when booting
   2023-09-24T16:58:28.871+00:00: Access control is not enabled for the database. Read and write access to data and configuration is unrestricted
   2023-09-24T16:58:28.871+00:00: vm.max_map_count is too low
------
```
looks good to me
