From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: set RETICULATE_PYTHON when rWrapper is set
Date: Fri, 21 Jul 2023 03:02:20 +0000
Message-ID: <244576.c1644919542@nixpkgs.nixlore.dev>
In-Reply-To: <244576@nixpkgs.nixlore.dev>
References: <244576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244576#issuecomment-1644919542
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually looking into reticulate currently to see if the python handling can be improved. I think it would be better if reticulate didn't source it from the path, but I haven't understood the code it uses to detect python yet. It would be better to improve reticulate as that would solve numerous problems such as this.
