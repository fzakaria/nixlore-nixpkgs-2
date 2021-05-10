From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slim libc on all platforms
Date: Mon, 10 May 2021 15:58:54 +0000
Message-ID: <122416.c836881200@nixpkgs.nixlore.dev>
In-Reply-To: <122416@nixpkgs.nixlore.dev>
References: <122416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122416#issuecomment-836881200
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I can't see any option in `configure.ac` allowing glibc without embedded libiconv.  I wouldn't like us to maintain some nontrivial patch to get that.

Another problem I see is with security updates.  For glibc we use their stable branches, for libiconv I see just master.  The latest release is two years old and thus surely missing some of those recent CVE fixes.
