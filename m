From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra_unstable: 2022-09-08 -> 2022-10-22
Date: Tue, 01 Nov 2022 06:58:25 +0000
Message-ID: <197173.c1298103311@nixpkgs.nixlore.dev>
In-Reply-To: <197173@nixpkgs.nixlore.dev>
References: <197173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197173#issuecomment-1298103311
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, on the first run I've done with nixpkgs-review I am getting this:

```
The following jobs failed:
+--------------------------------------+-----------------------------+
| Job ID                               | Test File                   |
+--------------------------------------+-----------------------------+
| 05157FA4-596A-11ED-9A3A-BEB4E5FA44D7 | scripts/hydra-create-user.t |
| 05159A2A-596A-11ED-9A3A-BEB4E5FA44D7 | scripts/hydra-init.t        |
+--------------------------------------+-----------------------------+
```

```
Caught exception in subtest: Can't call method "password" on an undefined value at scripts/hydra-create-user.t line 18.

scripts/hydra-init.t line 34
(  DIAG  )  job 87    | +-----+----+-------+
(  DIAG  )  job 87    | | GOT | OP | CHECK |
(  DIAG  )  job 87    | +-----+----+-------+
(  DIAG  )  job 87    | | -1  | eq | 0     |
```


I'll retry (a few times if needed).
