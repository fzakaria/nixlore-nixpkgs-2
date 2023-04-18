From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlit: 1.18.1 -> 1.21.0
Date: Tue, 18 Apr 2023 18:36:41 +0000
Message-ID: <226329.c1513629805@nixpkgs.nixlore.dev>
In-Reply-To: <226329@nixpkgs.nixlore.dev>
References: <226329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226329#issuecomment-1513629805
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do wonder how useful this is as a package using buildPythonApplication - I thought to do anything useful with streamlit you had to supply it with python code that AFAIK has to do an import streamlit. It would seem to me adding this to python3Packages would make for a more useful package. And it's not as though we override its dependencies a lot. :shrug:

It does come with a `streamlit` binary, though, which is required for the web server. The documentation has this example: `streamlit run myfile.py`. So the library alone probaly isn't (that) useful when the script isn't run via the `streamlit` cli. I would say nothing needs to be changed in this regard.
