From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 90: graylog-3.3.2: 1 advisory [8.1]
Date: Mon, 27 Jul 2020 14:44:25 +0000
Message-ID: <94001.c664440089@nixpkgs.nixlore.dev>
In-Reply-To: <94001@nixpkgs.nixlore.dev>
References: <94001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94001#issuecomment-664440089
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm the issue. It is well known for a while and I am a bit surprised to see it with a CVE assigned now.

That aside, the linked CVE talks about versions before 3.3.3 being affected. Version 3.3.3 has not been released as of now (just checked a minute ago).

I am not sure whether a fix will be included in 3.3.3 as it severely changes existing behavior and will break a lot of existing setups (I operate at least two systems that rely on the currently broken implementation 🤷‍♂️). 

Should we just follow upstream if they release a fix in 3.3.3 and include it in 20.03 even though it might break existing setups?

/cc @Ma27
