From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckdb: 0.9.0 -> 0.9.1
Date: Wed, 11 Oct 2023 15:11:24 +0000
Message-ID: <260423.c1757915442@nixpkgs.nixlore.dev>
In-Reply-To: <260423@nixpkgs.nixlore.dev>
References: <260423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260423#issuecomment-1757915442
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built `python311Packages.ibis-framework` again in your branch and got the same error, seemingly when trying to grab https://storage.googleapis.com/ibis-examples/data/stormer.csv.gz, but I can download that file separately.
```
E           requests.exceptions.ConnectionError: HTTPSConnectionPool(host='storage.googleapis.com', port=443): Max retries exceeded with url: /ibis-examples/data/stormer.csv.gz (Caused by NewConnectionError('<urllib3.connection.HTTPSConnection object at 0x2a77bb490>: Failed to establish a new connection: [Errno 8] nodename nor servname provided, or not known'))
```
(Not an expert on what environment or capabilities Nix has on MacOS, but I do have the sandbox enabled.)
