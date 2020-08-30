From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sane doesn't see sane-airscan
Date: Sun, 30 Aug 2020 12:06:40 +0000
Message-ID: <96635.c683412483@nixpkgs.nixlore.dev>
In-Reply-To: <96635@nixpkgs.nixlore.dev>
References: <96635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96635#issuecomment-683412483
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tex, did you logout/login after switching the config? Sane relies on `LD_LIBRARY_PATH`, which will be updated next time you initialize your session (inaccurate explanation, but it's too keep it simple)
