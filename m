From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchPythonRequirements: init (fixed output pypi fetcher)
Date: Sat, 01 May 2021 20:19:40 +0000
Message-ID: <121425.c830688924@nixpkgs.nixlore.dev>
In-Reply-To: <121425@nixpkgs.nixlore.dev>
References: <121425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121425#issuecomment-830688924
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback. I will add some docs soon.
I agree, there are potentially a few things that could change the hash. Also the resolver in pip is updated sometimes. An update of pip could result in a changed output as well.
It would be good if inputs of FODs would affect the hash as well. Wasn't there an RFC about this?
