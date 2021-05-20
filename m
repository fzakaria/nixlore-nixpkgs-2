From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minio: access key is not properly set
Date: Thu, 20 May 2021 20:46:10 +0000
Message-ID: <123759.c845465119@nixpkgs.nixlore.dev>
In-Reply-To: <123759@nixpkgs.nixlore.dev>
References: <123759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123759#issuecomment-845465119
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@antoinerg While the variables are deprecated, they are [still supported](https://github.com/minio/minio/blob/master/cmd/common-main.go#L311) by minio. So I'm not sure this is really the cause of the breakage.

However I will update the module to make use of the new variables and maybe even rename (or alias) the current options to make it consistent.
