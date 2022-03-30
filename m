From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] minio: 2021-10-27T16-29-42Z -> 2022-01-08T03-11-54Z
Date: Wed, 30 Mar 2022 02:54:10 +0000
Message-ID: <155376.c1082567166@nixpkgs.nixlore.dev>
In-Reply-To: <155376@nixpkgs.nixlore.dev>
References: <155376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155376#issuecomment-1082567166
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there something missing to get this merged?

As was mentioned cherry-picks from master should be used. That means these five commits need to be picked with `-x`.

- c45c58d7dc67f65ab607604907ae79bc41a782ad
- 435a8c34bd205dc7a0557e02cf7a4b5180be8bcc
- f687526593148b136100f297f316348ce2a583b7
- c63a60d8ca8284aa2271eb8fb7062d69c9edbbeb
- f4f9fc8d96683e1278b9329bcca5dea2f6252796
