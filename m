From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: don't rely on patch timestamps in build
Date: Sun, 21 Mar 2021 16:32:56 +0000
Message-ID: <117127.c803617069@nixpkgs.nixlore.dev>
In-Reply-To: <117127@nixpkgs.nixlore.dev>
References: <117127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117127#issuecomment-803617069
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume that the `bash` change needs to go through `staging`. Perhaps it can be split from the `bash_5` change, which is the only one causing a real problem right now and can go through `master`.
