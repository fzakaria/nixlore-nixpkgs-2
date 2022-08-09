From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UnityHub new 3.0 package change
Date: Tue, 09 Aug 2022 23:09:56 +0000
Message-ID: <176783.c1209980554@nixpkgs.nixlore.dev>
In-Reply-To: <176783@nixpkgs.nixlore.dev>
References: <176783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176783#issuecomment-1209980554
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird error I'm getting when I'm trying to open say Preferences or the Package Manager in the unity editor.... I have no idea what this is from, am I missing gtk stuff?
```
Caught fatal signal - signo:11 code:128 errno:0 addr:(nil)
--
2 | Obtained 27 stack frames.
3 | #0  0x007f9571e3dbf0 in __sigaction
4 | #1  0x007f95757da099 in g_type_check_instance
5 | #2  0x007f95757ce854 in g_signal_handlers_disconnect_matched
6 | #3  0x00558232df9a13 in DisconnectGtkSignal(void*, GtkCallbackResponse (*)(), void*)
7 | #4  0x005582326a438d in MenuItem::~MenuItem()
8 | #5  0x005582326a8a23 in RemoveItemFromMenu(std::list<MenuItem, std::allocator<MenuItem> >*, core::basic_string_ref<char>)
9 | #6  0x005582326a8a63 in RemoveItemFromMenu(std::list<MenuItem, std::allocator<MenuItem> >*, core::basic_string_ref<char>)
10 | #7  0x005582326a88a3 in MenuController::RemoveMenuItem(core::basic_string_ref<char>)
11 | #8  0x0055823133c64c in Menu_CUSTOM_RemoveMenuItem(ScriptingBackendNativeStringPtrOpaque*)
12 | #9  0x000000426fa749 in (wrapper managed-to-native) UnityEditor.Menu:RemoveMenuItem (string)
13 | #10 0x000000426f899e in UnityEditor.EditorApplication/<>c__DisplayClass103_0:<CallDelayed>b__0 ()
14 | #11 0x007f93cd846228 in mono_get_runtime_build_info
15 | #12 0x007f93cd9e4f0e in mono_runtime_invoke
16 | #13 0x007f93cd9e4e58 in mono_runtime_invoke
17 | #14 0x00558231c1de63 in scripting_method_invoke(ScriptingMethodPtr, ScriptingObjectPtr, ScriptingArguments&, ScriptingExceptionPtr*, bool)
18 | #15 0x00558231c199a7 in ScriptingInvocation::Invoke(ScriptingExceptionPtr*, bool)
19 | #16 0x00558231d45fdf in Scripting::UnityEditor::EditorApplicationProxy::Internal_InvokeTickEvents(ScriptingExceptionPtr*)
20 | #17 0x00558232d5b303 in Application::TickTimer()
21 | #18 0x00558232df8d5a in MainMessageIteration(void*)
22 | #19 0x007f957531cd04 in g_main_context_dispatch
23 | #20 0x007f957531d0a8 in g_main_context_iterate.constprop.0
24 | #21 0x007f957531d393 in g_main_loop_run
25 | #22 0x007f95723fa375 in gtk_main
26 | #23 0x00558232df7f17 in main
27 | #24 0x007f9571e2924e in __libc_start_call_main
28 | #25 0x007f9571e29309 in __libc_start_main
29 | #26 0x00558230fe0029 in _start
```
