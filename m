From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osl: 1.10.9 -> 1.11.17.0
Date: Sat, 23 Jul 2022 11:40:55 +0000
Message-ID: <182559.c1193111600@nixpkgs.nixlore.dev>
In-Reply-To: <182559@nixpkgs.nixlore.dev>
References: <182559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182559#issuecomment-1193111600
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something's not right with boost right now:
```
libs/python/src/exec.cpp: In function 'boost::python::api::object boost::python::exec_file(const char*, boost::python::api::object, boost::python::api::object)':
libs/python/src/exec.cpp:109:14: error: '_Py_fopen' was not declared in this scope; did you mean '_Py_wfopen'?
  109 |   FILE *fs = _Py_fopen(f, "r");
      |              ^~~~~~~~~
      |              _Py_wfopen
```
