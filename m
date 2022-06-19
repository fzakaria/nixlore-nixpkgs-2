From: "Birdthatcantfly" <Birdthatcantfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spidermonkey_91 can't be built on i686
Date: Sun, 19 Jun 2022 17:33:54 +0000
Message-ID: <177923.c1159781484@nixpkgs.nixlore.dev>
In-Reply-To: <177923@nixpkgs.nixlore.dev>
References: <177923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177923#issuecomment-1159781484
X-GitHub-Login: Birdthatcantfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lostnet I've got this error:
```
In file included from Unified_cpp_js_src_jit2.cpp:20:
/build/firefox-91.10.0/js/src/jit/CacheIR.cpp: In member function 'js::jit::AttachDecision js::jit::GetPropIRGenerator::tryAttachPrimitive(js::jit::ValOperandId, JS::HandleId)':
/build/firefox-91.10.0/js/src/jit/CacheIR.cpp:2128:14: warning: 'protoKey' may be used uninitialized in this function [-Wmaybe-uninitialized]
 2128 |   JSProtoKey protoKey;
      |              ^~~~~~~~
make[3]: Leaving directory '/build/firefox-91.10.0/obj/js/src/wasm'
In file included from Unified_cpp_js_src_jit3.cpp:2:
/build/firefox-91.10.0/js/src/jit/CodeGenerator.cpp: In member function 'void js::jit::CodeGenerator::emitIonToWasmCallBase(js::jit::LIonToWasmCallBase<NumDefs>*) [with unsigned int NumDefs = 1]':
/build/firefox-91.10.0/js/src/jit/CodeGenerator.cpp:15441:26: warning: 'argMir' may be used uninitialized in this function [-Wmaybe-uninitialized]
15441 |     ABIArg arg = abi.next(argMir);
      |                  ~~~~~~~~^~~~~~~~
/build/firefox-91.10.0/js/src/jit/CodeGenerator.cpp: In member function 'void js::jit::CodeGenerator::emitIonToWasmCallBase(js::jit::LIonToWasmCallBase<NumDefs>*) [with unsigned int NumDefs = 2]':
/build/firefox-91.10.0/js/src/jit/CodeGenerator.cpp:15441:26: warning: 'argMir' may be used uninitialized in this function [-Wmaybe-uninitialized]
15441 |     ABIArg arg = abi.next(argMir);
      |                  ~~~~~~~~^~~~~~~~
make[3]: Leaving directory '/build/firefox-91.10.0/obj/js/src/jit'
make[2]: Leaving directory '/build/firefox-91.10.0/obj'
make[1]: *** [/build/firefox-91.10.0/config/recurse.mk:34: compile] Error 2
make[1]: Leaving directory '/build/firefox-91.10.0/obj'
make: *** [/build/firefox-91.10.0/config/rules.mk:355: default] Error 2
```
