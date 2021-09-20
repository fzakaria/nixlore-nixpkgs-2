From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: writeResholve and writeResholveBin
Date: Mon, 20 Sep 2021 23:47:29 +0000
Message-ID: <138442.c923440529@nixpkgs.nixlore.dev>
In-Reply-To: <138442@nixpkgs.nixlore.dev>
References: <138442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138442#issuecomment-923440529
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that looks exactly like what I was thinking. I had some nits on the implementation itself but the functionality looked good. One missing feature is allowing to specify our own shell. Since users of resholve are likely writing "real" scripts it would be nice if they could pick the shell that they want to do it in.
