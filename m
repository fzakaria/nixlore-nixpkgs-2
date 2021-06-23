From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-language-server: init at 1.1.1
Date: Wed, 23 Jun 2021 08:30:40 +0000
Message-ID: <118348.c866641115@nixpkgs.nixlore.dev>
In-Reply-To: <118348@nixpkgs.nixlore.dev>
References: <118348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118348#issuecomment-866641115
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a heads-up, I also gave up on kotlin-language-server for now. It seems impossible to "go to definition" into dependencies, which makes it too awkward to effectively work on kotlin code for me. As (in my case) most dependencies are in Java, it would require collaboration with a java language server, which is something that upstream has to implement AFAICS (related https://github.com/fwcd/kotlin-language-server/issues/247.
