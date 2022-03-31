From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsoncpp: enable static and USING_SECURE_MEMORY
Date: Thu, 31 Mar 2022 07:55:02 +0000
Message-ID: <166415.c1084225760@nixpkgs.nixlore.dev>
In-Reply-To: <166415@nixpkgs.nixlore.dev>
References: <166415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166415#issuecomment-1084225760
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao not sure how that works given that we would then basically have two outputs which need their own pkg-config files. can you give me a suggestion how to do that? from looking at the nixpkgs docs i don't understand how consuming packages would find the right pkg-config file telling the path to the static output when linking statically
