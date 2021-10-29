From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp_4: init at 4.0.1
Date: Fri, 29 Oct 2021 00:10:07 +0000
Message-ID: <137707.c954311305@nixpkgs.nixlore.dev>
In-Reply-To: <137707@nixpkgs.nixlore.dev>
References: <137707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137707#issuecomment-954311305
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It should be easier to fix beam than to keep another version of arrow-cpp

I don't think so. arrow is a serialization library/format, so major version changes really can result in breaking things, eg. tensorflow-datasets would not be able to load its serialized datasets.
