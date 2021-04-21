From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sasquatch: 4.3 -> 4.4
Date: Wed, 21 Apr 2021 18:26:16 +0000
Message-ID: <119996.c824267493@nixpkgs.nixlore.dev>
In-Reply-To: <119996@nixpkgs.nixlore.dev>
References: <119996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119996#issuecomment-824267493
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @SuperSandro2000,

Question about the `lz4 ? null` becoming `lz4` (and the related `assert...` removal):
  * Why? What's the point of including `lz4` if `lz4Support` is `False`?
  * Was that superfluous before? Why?

Thanks :slightly_smiling_face:
