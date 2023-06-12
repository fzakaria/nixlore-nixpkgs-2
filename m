From: "o8opi" <o8opi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deprecate tsocks
Date: Mon, 12 Jun 2023 20:15:44 +0000
Message-ID: <237420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237420
X-GitHub-Login: o8opi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

tsocks last build was in 2013. the package is no longer maintained and its features are covered by torsocks.

I don't think we have any reason to keep this package:

7102ef5d49171bf1d42461df828773a41f78037d 
> torsocks and tsocks are not equivalent. torsocks needs a tor proxy for DNS, tsocks do not.

This is no longer accurate: https://gitlab.torproject.org/legacy/trac/-/wikis/doc/torsocks


### Notify maintainers

@edwtjo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237420
