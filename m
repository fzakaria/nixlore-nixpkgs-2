From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis, qgis-ltr: fix dependencies on darwin
Date: Wed, 11 Jan 2023 17:57:36 +0000
Message-ID: <157862.c1379273085@nixpkgs.nixlore.dev>
In-Reply-To: <157862@nixpkgs.nixlore.dev>
References: <157862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157862#issuecomment-1379273085
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah -- it's two different packages. 3.28.2 is `qgis`, which has a minor release every four months. 3.22 is `qgis-ltr`, which happen every three minor release cycles. The two packages sit in parallel but -- unless I made an oversight -- don't overlap at all. The crash occurs with both `qgis` and `qgis-ltr` though, since they do have similar build processes. My guess is once it's solved for one, that will apply to the other.
