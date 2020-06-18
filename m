From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Nixops: update boto3, botocore and awscli
Date: Thu, 18 Jun 2020 16:34:19 +0000
Message-ID: <91047.c646150123@nixpkgs.nixlore.dev>
In-Reply-To: <91047@nixpkgs.nixlore.dev>
References: <91047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91047#issuecomment-646150123
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's already other versions of boto* in `staging-next` - see https://github.com/NixOS/nixpkgs/pull/90627.

If `nixops` only works with specific versions of it, and can't keep up,  it'd probably be better if it'd use pinned versions internally.
