From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hassil: 0.1.3 -> 0.1.4
Date: Sun, 01 Jan 2023 03:15:46 +0000
Message-ID: <208219.c1368338617@nixpkgs.nixlore.dev>
In-Reply-To: <208219@nixpkgs.nixlore.dev>
References: <208219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208219#issuecomment-1368338617
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oddly enough the antlr files don't land in the final package, while they are part of the pypi sdist. The example still works.

```
lib/
lib/python3.10/
lib/python3.10/site-packages/
lib/python3.10/site-packages/hassil/
lib/python3.10/site-packages/hassil/VERSION
lib/python3.10/site-packages/hassil/__init__.py
lib/python3.10/site-packages/hassil/__main__.py
lib/python3.10/site-packages/hassil/__pycache__/
lib/python3.10/site-packages/hassil/__pycache__/__init__.cpython-310.pyc
lib/python3.10/site-packages/hassil/__pycache__/__main__.cpython-310.pyc
lib/python3.10/site-packages/hassil/__pycache__/_resources.cpython-310.pyc
lib/python3.10/site-packages/hassil/__pycache__/expression.cpython-310.pyc
lib/python3.10/site-packages/hassil/__pycache__/expression_listener.cpython-310.pyc
lib/python3.10/site-packages/hassil/__pycache__/intents.cpython-310.pyc
lib/python3.10/site-packages/hassil/__pycache__/parse.cpython-310.pyc
lib/python3.10/site-packages/hassil/__pycache__/recognize.cpython-310.pyc
lib/python3.10/site-packages/hassil/__pycache__/sample.cpython-310.pyc
lib/python3.10/site-packages/hassil/__pycache__/util.cpython-310.pyc
lib/python3.10/site-packages/hassil/_resources.py
lib/python3.10/site-packages/hassil/expression.py
lib/python3.10/site-packages/hassil/expression_listener.py
lib/python3.10/site-packages/hassil/grammar/
lib/python3.10/site-packages/hassil/grammar/HassILGrammarLexer.py
lib/python3.10/site-packages/hassil/grammar/HassILGrammarListener.py
lib/python3.10/site-packages/hassil/grammar/HassILGrammarParser.py
lib/python3.10/site-packages/hassil/grammar/HassILGrammarVisitor.py
lib/python3.10/site-packages/hassil/grammar/__init__.py
lib/python3.10/site-packages/hassil/grammar/__pycache__/
lib/python3.10/site-packages/hassil/grammar/__pycache__/HassILGrammarLexer.cpython-310.pyc
lib/python3.10/site-packages/hassil/grammar/__pycache__/HassILGrammarListener.cpython-310.pyc
lib/python3.10/site-packages/hassil/grammar/__pycache__/HassILGrammarParser.cpython-310.pyc
lib/python3.10/site-packages/hassil/grammar/__pycache__/HassILGrammarVisitor.cpython-310.pyc
lib/python3.10/site-packages/hassil/grammar/__pycache__/__init__.cpython-310.pyc
lib/python3.10/site-packages/hassil/intents.py
lib/python3.10/site-packages/hassil/parse.py
lib/python3.10/site-packages/hassil/py.typed
lib/python3.10/site-packages/hassil/recognize.py
lib/python3.10/site-packages/hassil/sample.py
lib/python3.10/site-packages/hassil/util.py
lib/python3.10/site-packages/hassil-0.1.4.dist-info/
lib/python3.10/site-packages/hassil-0.1.4.dist-info/INSTALLER
lib/python3.10/site-packages/hassil-0.1.4.dist-info/LICENSE.md
lib/python3.10/site-packages/hassil-0.1.4.dist-info/METADATA
lib/python3.10/site-packages/hassil-0.1.4.dist-info/RECORD
lib/python3.10/site-packages/hassil-0.1.4.dist-info/REQUESTED
lib/python3.10/site-packages/hassil-0.1.4.dist-info/WHEEL
lib/python3.10/site-packages/hassil-0.1.4.dist-info/direct_url.json
lib/python3.10/site-packages/hassil-0.1.4.dist-info/entry_points.txt
lib/python3.10/site-packages/hassil-0.1.4.dist-info/top_level.txt
