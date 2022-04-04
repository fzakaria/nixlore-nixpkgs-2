From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No users.users.*.hashedPasswordFile option
Date: Mon, 04 Apr 2022 07:50:20 +0000
Message-ID: <165858.c1087227828@nixpkgs.nixlore.dev>
In-Reply-To: <165858@nixpkgs.nixlore.dev>
References: <165858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165858#issuecomment-1087227828
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a common misunderstanding due to the bad naming of these options:

- `password` → string of plaintext password
- `hashedPassword` → string of password hash
- `passwordFile` → file containing password hash

So, what you want already exists and it's `passwordFile`.
