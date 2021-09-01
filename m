From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 20.1.8 -> {20.1.17, 20.2.14, 21.1.7}
Date: Wed, 01 Sep 2021 07:44:59 +0000
Message-ID: <124378.c910027238@nixpkgs.nixlore.dev>
In-Reply-To: <124378@nixpkgs.nixlore.dev>
References: <124378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124378#issuecomment-910027238
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I thought about one more thing. Not sure about the commit message. Some people find it important to use specifically worded commit messages. Possibly it is better to have several commits, with messages:
```
cockroachdb: 20.1.8 -> 20.1.17
cockroachdb_20_2: init at 20.2.14
cockroachdb_21_1: init at 21.1.7
```
But I'm not sure whether that's worth splitting the commit up into three.
