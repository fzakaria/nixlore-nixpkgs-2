From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stork: 1.3.0 -> 1.4.0
Date: Tue, 01 Feb 2022 07:52:30 +0000
Message-ID: <157416.c1026561314@nixpkgs.nixlore.dev>
In-Reply-To: <157416@nixpkgs.nixlore.dev>
References: <157416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157416#issuecomment-1026561314
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing and reporting the next failure! Unfortunately, looks like we'll have to wait for someone who knows what they're doing with Darwin to come along. In the meantime I'll rollback to before the addition of `Security` to `buildInputs`.
