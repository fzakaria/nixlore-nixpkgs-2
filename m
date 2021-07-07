From: "jspricke" <jspricke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flann: refactor
Date: Wed, 07 Jul 2021 21:01:31 +0000
Message-ID: <129491.c875930017@nixpkgs.nixlore.dev>
In-Reply-To: <129491@nixpkgs.nixlore.dev>
References: <129491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129491#issuecomment-875930017
X-GitHub-Login: jspricke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mikepurvis 
are you sure your `flann.pc` is correct?
What is the output of `pkg-config --libs flann`?
Your log contains `-lflann -lflann_cpp` which should be from pkg-config if I read the `FindFLANN.cmake` correct.
