From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicity: S3 backups fail with "boto" not being found.
Date: Thu, 23 Jun 2022 01:10:19 +0000
Message-ID: <174247.c1163815778@nixpkgs.nixlore.dev>
In-Reply-To: <174247@nixpkgs.nixlore.dev>
References: <174247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174247#issuecomment-1163815778
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, you are supposed to use `boto3+s3` URI scheme: https://gitlab.com/duplicity/duplicity/-/issues/16#note_406491139
