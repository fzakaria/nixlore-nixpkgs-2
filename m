From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discourse: 2.6.5 -> 2.7.0
Date: Wed, 26 May 2021 23:10:21 +0000
Message-ID: <124505.c849178630@nixpkgs.nixlore.dev>
In-Reply-To: <124505@nixpkgs.nixlore.dev>
References: <124505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124505#issuecomment-849178630
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone tried importing a backup yet? I had a backup from version 2.7.0.beta7 that I tried to import to 2.7.0 and got an error:

```
[2021-05-25 17:16:19] Restoring dump file... (this may take a while)
[2021-05-25 17:16:19] SET
[2021-05-25 17:16:19] SET
[2021-05-25 17:16:19] SET
[2021-05-25 17:16:19] SET
[2021-05-25 17:16:19] SET
[2021-05-25 17:16:19] set_config
[2021-05-25 17:16:19] ------------
[2021-05-25 17:16:19] (1 row)
[2021-05-25 17:16:19] SET
[2021-05-25 17:16:19] SET
[2021-05-25 17:16:19] SET
[2021-05-25 17:16:19] SET
[2021-05-25 17:16:19] SET
[2021-05-25 17:16:19] CREATE TABLE
[2021-05-25 17:16:19] CREATE SEQUENCE
[2021-05-25 17:16:19] ALTER SEQUENCE
[2021-05-25 17:16:19] CREATE TABLE
[2021-05-25 17:16:19] CREATE SEQUENCE
[2021-05-25 17:16:19] ALTER SEQUENCE
[2021-05-25 17:16:19] CREATE TABLE
[2021-05-25 17:16:19] CREATE SEQUENCE
[2021-05-25 17:16:19] ALTER SEQUENCE
[2021-05-25 17:16:19] CREATE TABLE
[2021-05-25 17:16:19] ERROR:  syntax error at or near "AS"
[2021-05-25 17:16:19] LINE 2:     AS integer
[2021-05-25 17:16:19] ^
[2021-05-25 17:16:19] EXCEPTION: psql failed:             ^
```
