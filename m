From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minio: declarative creation of buckets/groups/policies/users (#89559)
Date: Fri, 18 Mar 2022 12:45:16 +0000
Message-ID: <164235.c1072376431@nixpkgs.nixlore.dev>
In-Reply-To: <164235@nixpkgs.nixlore.dev>
References: <164235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164235#issuecomment-1072376431
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Hm, you might be right on that. The solution is not really declarative, do you have any proposal on how we could have s3 stuff like buckets, policies and users scripted in minio with nix? I have looked at the config files that get generated when you create these entities via the GUI, but I'm not sure how to create those from nix directly.
