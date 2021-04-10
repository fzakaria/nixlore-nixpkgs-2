From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: Add 'source ranger' support
Date: Sat, 10 Apr 2021 20:16:23 +0000
Message-ID: <119052.r632949968@nixpkgs.nixlore.dev>
In-Reply-To: <119052@nixpkgs.nixlore.dev>
References: <119052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119052#pullrequestreview-632949968
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you can reuse the example we already include? https://github.com/ranger/ranger/blob/master/examples/shell_automatic_cd.sh

I.e., source it to define the function then just run that function? Might have to patch it to get `.ranger-wrapped` in there, of course.
