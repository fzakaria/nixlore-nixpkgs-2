From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libwebrtc
Date: Fri, 09 Oct 2020 00:46:49 +0000
Message-ID: <100062.c705901997@nixpkgs.nixlore.dev>
In-Reply-To: <100062@nixpkgs.nixlore.dev>
References: <100062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100062#issuecomment-705901997
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got the cloning to work, problem is there's a list of deps in ${src}/DEPS that it tries to pull in

Should be possible to take those deps and also create fake git repos
