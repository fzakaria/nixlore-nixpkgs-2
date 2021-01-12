From: "InLaw" <InLaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3x vs Python3xFull # interpreter does not know about replaced/stripped pacakges of minimal python called pkgs.python38
Date: Tue, 12 Jan 2021 18:02:13 +0000
Message-ID: <108840.c758836293@nixpkgs.nixlore.dev>
In-Reply-To: <108840@nixpkgs.nixlore.dev>
References: <108840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108840#issuecomment-758836293
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "works as designed"

For sure no one can force you to to the right thing but with python38 not knowing that modules/packages like tkinter are not installed - which is a bug (we all agree on, right?) - can not be called "works as designed" by a developer


```
print( help('modules tkinter') )

idlelib.calltip_w - A call-tip window class for Tkinter/IDLE.
idlelib.config_key - Dialog for building Tkinter accelerator key bindings
idlelib.idle_test.mock_tk - Classes that replace tkinter gui objects used by an object being tested.
idlelib.multicall - MultiCall - a class which inherits its methods from a Tkinter widget (Text, for
tkinter - Wrapper functions for Tcl/Tk.
```
