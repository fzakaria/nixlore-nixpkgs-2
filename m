From: "alpernebbi" <alpernebbi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitAndTools.git-annex-metadata-gui fails to build on latest master
Date: Tue, 19 Jan 2021 21:00:13 +0000
Message-ID: <108588.c763137928@nixpkgs.nixlore.dev>
In-Reply-To: <108588@nixpkgs.nixlore.dev>
References: <108588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108588#issuecomment-763137928
X-GitHub-Login: alpernebbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for mentioning me, I wasn't aware. Looks like the tests broke again because they check git-annex behaviour too strictly, but things actually still work. Should be fixed with https://github.com/alpernebbi/git-annex-adapter/commit/6c210d828e8a57b12c716339ad1bf15c31cd4a55 (pushed to master).
