From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 0.111.0 -> 0.111.4
Date: Thu, 18 Jun 2020 09:44:27 +0000
Message-ID: <90721.c645908032@nixpkgs.nixlore.dev>
In-Reply-To: <90721@nixpkgs.nixlore.dev>
References: <90721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90721#issuecomment-645908032
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

boto3 is broken atm. The botocore upgrade was reverted because breaking awscli. In this PR I bump both botocore and awscli.
