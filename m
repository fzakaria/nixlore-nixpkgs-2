From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix: build wkhtmltopdf with patched Qt4
Date: Tue, 01 Sep 2020 01:59:52 +0000
Message-ID: <96379.c684145929@nixpkgs.nixlore.dev>
In-Reply-To: <96379@nixpkgs.nixlore.dev>
References: <96379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96379#issuecomment-684145929
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added a commit that fixes the build on master. It was failing due to gcc9 update. gstreamer turned out to be unnecessary.
