From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.python-trovo: init at 0.1.5
Date: Sat, 26 Feb 2022 08:56:37 +0000
Message-ID: <156869.r894389983@nixpkgs.nixlore.dev>
In-Reply-To: <156869@nixpkgs.nixlore.dev>
References: <156869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156869#pullrequestreview-894389983
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pinning of `requests` needs to be relaxed.

```bash
       > /build/python-trovo-0.1.4/dist /build/python-trovo-0.1.4
       > Processing ./python_trovo-0.1.4-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement requests==2.26.0 (from python-trovo) (from versions: none)
       > ERROR: No matching distribution found for requests==2.26.0
````

Would be best if that could be handled upstream.
